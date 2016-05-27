From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: added option `security.acme.preliminarySelfsigned`
Date: Fri, 27 May 2016 16:19:14 +0000
Message-ID: <15562.c222190001@nixpkgs.nixlore.dev>
In-Reply-To: <15562@nixpkgs.nixlore.dev>
References: <15562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15562#issuecomment-222190001
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do we need an explicit configuration option? If for example nginx & acme are enabled, does the user have any reason to disable the bootstrap process? I can’t think of any.

Since you generalized it, maybe configure a few combinations that use it by default:

``` nix
config = mkIf c.security.acme.enabled {
  security.acme.preliminarySelfSigned = 
    mkIf (c.services.nginx.enabled || c.services.httpd.enabled) true;
}
```
