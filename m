From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Salt-master: external_auth with pam authentication fails
Date: Tue, 07 Nov 2017 16:53:48 +0000
Message-ID: <31330.c342547550@nixpkgs.nixlore.dev>
In-Reply-To: <31330@nixpkgs.nixlore.dev>
References: <31330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31330#issuecomment-342547550
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to its extensive modularity, there is a huge number of optional dependencies for Salt, and it's undesirable to include them all in the Nixpkgs version. It looks like `external_auth` with PAM authentication requires the `pam` library to be available, so you'll need to override the package in some way include it. You can try to `.override` the Salt package and include `pam` in the `extraInputs`. If that doesn't work, you'll likely need to use `overrideAttrs` to inject `pam` in somewhere else.

I have to run at the moment, but if you can't get it working with either of those, leave another comment, and I'll take another look.
