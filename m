From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stripping in multiple-output derivations
Date: Mon, 13 May 2013 12:20:46 +0000
Message-ID: <529.c17808108@nixpkgs.nixlore.dev>
In-Reply-To: <529@nixpkgs.nixlore.dev>
References: <529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529#issuecomment-17808108
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, May 13, 2013 at 05:18:43AM -0700, Bjørn Forsman wrote:

> How about this, match files either named *.so or have an executable bit set:
> 
> ```
> find $out -type f \( -name "*.so" -o -perm -111 \) -print0 | xargs -0 ls -l
> ```

Often '.so' is a symlink, I think.
