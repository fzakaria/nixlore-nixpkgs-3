From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: telegraf example doesn't generate correct toml file
Date: Mon, 25 Sep 2017 19:59:34 +0000
Message-ID: <27827.c331994805@nixpkgs.nixlore.dev>
In-Reply-To: <27827@nixpkgs.nixlore.dev>
References: <27827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27827#issuecomment-331994805
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should work:

  ```nix
{
   outputs = {
        influxdb = [{
          urls = ["https://influxdb.host.tld:8086"];
          database = "db";
          username = "username";
          password = "xxxxxxx";
          tagpass.host = ["tag"];
        }];
      };
}
```
