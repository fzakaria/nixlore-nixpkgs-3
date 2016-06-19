From: "zohl" <zohl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tt-rss service: init at 16.3
Date: Sun, 19 Jun 2016 22:17:46 +0000
Message-ID: <16132.c227023806@nixpkgs.nixlore.dev>
In-Reply-To: <16132@nixpkgs.nixlore.dev>
References: <16132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16132#issuecomment-227023806
X-GitHub-Login: zohl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gebner, thanks for the point! I've fixed all boolean options.

I also added options for phpfpm pool and nginx virtual host with default configurations, so tt-rss can be started by the following (pseudo)code:

```
services.nginx = {
  enable = true;
};

services.tt-rss = {
  enable = true;
  selfUrlPath = "http://localhost";
  database = { ... };
};

services.postgresql = { ... };
```

Since there is not so much non-trivial stuff, I guess there is no need to add notes into the manual.
And as the virtual hosts were employed here, this PR requires #15862.

PS. There were changes in phpfpm service. I needed to get `listen` parameter in a nix-expression, so it was only natural to rewrite pools option so. Unfortunately it will break existing configurations, so be careful!
