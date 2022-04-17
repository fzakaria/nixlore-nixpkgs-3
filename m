From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: live kernel patching using kexec
Date: Sun, 17 Apr 2022 17:24:29 +0000
Message-ID: <10726.c1100919550@nixpkgs.nixlore.dev>
In-Reply-To: <10726@nixpkgs.nixlore.dev>
References: <10726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10726#issuecomment-1100919550
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CRIU doesn't appear to want to dump itself (understandable), so it would have to be started in a `systemd` slice, dumping all other `systemd` children. What remains to be figured out is how to slide a new `systemd` underneath our newly restored process tree. Well, that or we wrap the entire running system in a thin namespace and have CRIU alongside it.
