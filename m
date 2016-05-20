From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: added option `security.acme.preliminarySelfsigned`
Date: Fri, 20 May 2016 22:56:47 +0000
Message-ID: <15562.c220737478@nixpkgs.nixlore.dev>
In-Reply-To: <15562@nixpkgs.nixlore.dev>
References: <15562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15562#issuecomment-220737478
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda Indeed, having it independent of nginx would be nice. I've changed the PR to have `preliminarySelfsigned`. When enabled, the `acme-selfsigned-certificates` and `acme-certificates` targets can be used from any other service to specify when it needs to start.

Example configuration:

```
  security.acme.preliminarySelfsigned = true;
  systemd.services.nginx = {
    after = [ "acme-selfsigned-certificates.target" ];
    wants = [ "acme-selfsigned-certificates.target" "acme-certificates.target" ];
  };
```
