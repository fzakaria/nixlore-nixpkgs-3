From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID wrappers (i.e. `sudo`) do not work in FHSEnvs
Date: Thu, 24 Jun 2021 07:34:45 +0000
Message-ID: <69338.c867411061@nixpkgs.nixlore.dev>
In-Reply-To: <69338@nixpkgs.nixlore.dev>
References: <69338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69338#issuecomment-867411061
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On a second thought, that probably won't work. Sudo depends on all kinds of external files which a userns could freely override.

The only viable solution I see is to have a sudo proxy on the host which a fake sudo inside an FHSEnv could communicate with and get its privileges from.

Just saw that this is a duplicate of https://github.com/NixOS/nixpkgs/issues/42117 though, so I'm closing this.
