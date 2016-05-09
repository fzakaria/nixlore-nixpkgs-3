From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-install: mkdir /run/user/0
Date: Mon, 09 May 2016 09:47:55 +0000
Message-ID: <14759.c217821603@nixpkgs.nixlore.dev>
In-Reply-To: <14759@nixpkgs.nixlore.dev>
References: <14759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14759#issuecomment-217821603
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that would be the simplest fix, but after "blacklisting" like 6-7 environment variables (like we do now)  it doesn't sound a very robust approach. And if we ever want to (officially) support running `nixos-install` from a non-NixOS standalone Nix installation, the problem likely becomes even worse.
