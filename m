From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Verify that configuration is syntactically correct
Date: Thu, 28 Jul 2016 11:30:22 +0000
Message-ID: <17208.c235869590@nixpkgs.nixlore.dev>
In-Reply-To: <17208@nixpkgs.nixlore.dev>
References: <17208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17208#issuecomment-235869590
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that `nginx -t` doesn't output the `syntax is ok` line if it fails to load the SSL files.

On my computer, running `nginx -t -c /tmp/nginx.conf` says `syntax is ok` on the following file, but if I uncomment the ssl-related lines, I don't get the line anymore (and hence the builder fails). 

```
user nginx nginx;
daemon off;

events {}

http {
  server {
    server_name test
    listen 443;
    # ssl on;
    # ssl_certificate /nonexistent-cert.pem;
    # ssl_certificate_key /nonexistent-key.pem;
  }
}
```
