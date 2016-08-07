From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some of the default fonts are nonfree, and not marked as such
Date: Sun, 07 Aug 2016 19:08:21 +0000
Message-ID: <17571.c238101799@nixpkgs.nixlore.dev>
In-Reply-To: <17571@nixpkgs.nixlore.dev>
References: <17571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17571#issuecomment-238101799
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the fallback fonts get to the closure of anything depending on fontconfig. ~10 MiB isn't small, although most machines will likely contain DejaVu anyway. We added it during time where it was relatively common to break fontconfig by /etc from a different version and in such case you only have the fallback font.
