From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx service: add nested locations support
Date: Wed, 22 Dec 2021 22:59:40 +0000
Message-ID: <40303.c999929347@nixpkgs.nixlore.dev>
In-Reply-To: <40303@nixpkgs.nixlore.dev>
References: <40303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40303#issuecomment-999929347
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have used this for sub-locations like those:

```
          locations = {
            "/private/" = {
              extraConfig = ''
                auth_basic "Secret area";
                auth_basic_user_file /root/private-htpasswd;
              '';
              locations."/private/files/".extraConfig = "autoindex on;";
            };
```
