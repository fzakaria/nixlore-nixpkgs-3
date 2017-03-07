From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx service: add commonHttpConfig option
Date: Tue, 07 Mar 2017 00:16:10 +0000
Message-ID: <23279.c284578394@nixpkgs.nixlore.dev>
In-Reply-To: <23279@nixpkgs.nixlore.dev>
References: <23279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23279#issuecomment-284578394
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to bump this because I don't think the use case is understood. `appendHttpConfig` does not satisfy my particular needs. Here is a small nginx config to demonstrate:
```
error_log  stderr;

events {

}

http {
  server {
    listen 80;
    server_name "my.bla.com";
    access_log   logs/my.bla.access.log  myformat;
  }
  server {
    listen 80;
    server_name "my.other.com";
    access_log   logs/my.other.access.log  combined;
  }

  # where appendHttpConfig would be placed.
  log_format myformat '$remote_addr - $remote_user [$time_local]  $status '
    '"$request" $body_bytes_sent "$http_referer" '
    '"$http_user_agent" "$http_x_forwarded_for"';
}
```
Checking nginx config file shows this `emerg` error as mentioned in the original description and my comment above.
```
$ nginx -t -c $PWD/crap2.conf
2017/03/06 18:14:19 [emerg] 20069#0: unknown log format "myformat" in <bla>/crap2.conf:9
nginx: configuration file <bla>/crap2.conf test failed
```
Hopefully that illustrates the problem with `appendHttpConfig`.
