From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Node.js 11 is EOL
Date: Sat, 21 Sep 2019 09:50:13 +0000
Message-ID: <69008.c533784644@nixpkgs.nixlore.dev>
In-Reply-To: <69008@nixpkgs.nixlore.dev>
References: <69008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69008#issuecomment-533784644
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's relatively new `meta.knownVulnerabilities` attribute, causing packages to be unusable by default but people can explicitly override.  EDIT: we use this e.g. for old firefox branches like
```nix
{
    meta.knownVulnerabilities = [ "Support ended in August 2018." ];
}
```
