From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Money-Manager-Ex: 0.9.5.1 -> 1.2.7
Date: Thu, 08 Sep 2016 14:34:12 +0000
Message-ID: <18402.c245617605@nixpkgs.nixlore.dev>
In-Reply-To: <18402@nixpkgs.nixlore.dev>
References: <18402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18402#issuecomment-245617605
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't import `pkgs` but rather `wxGTK` and in `all-packages.nix` do something like:

```
mmex = callPackage ../applications/office/mmex { 
  wxGTK = wxGTK30.override { withWebKit = true; };
};
```
