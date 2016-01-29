From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pre-generate fontconfig caches
Date: Fri, 29 Jan 2016 13:27:27 +0000
Message-ID: <12668.c176753058@nixpkgs.nixlore.dev>
In-Reply-To: <12668@nixpkgs.nixlore.dev>
References: <12668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12668#issuecomment-176753058
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this PR is a good way how to do it, at least in principle. They're system-wide fonts, so it makes sense to distribute with the caches and thus share the data among users.

I'm slightly hesitant about the order of `<cachedir>` entries. This PR will make the pre-generated the first one which is probably not good. The docs claim _the directory that can be accessed first in the list will be used to store the cache files_, so the directory would be in danger of being written to, e.g. by root if `nix.readOnlyStore = false`.
