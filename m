From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: reduce closure size
Date: Sun, 28 Feb 2016 09:50:55 +0000
Message-ID: <13514.c189832503@nixpkgs.nixlore.dev>
In-Reply-To: <13514@nixpkgs.nixlore.dev>
References: <13514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13514#issuecomment-189832503
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, very strange -- only several specific libraries are affected (when I was testing I went through random ones in each directory), Looks like a bug in Samba's installer scripts which set rpath. I've restored the `postFixup` but added a comment and limited its scope to libraries only. Size is still down to 57M.
