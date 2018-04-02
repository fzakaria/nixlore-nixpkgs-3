From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnused: 4.4 -> 4.5
Date: Mon, 02 Apr 2018 14:17:32 +0000
Message-ID: <38332.c377938871@nixpkgs.nixlore.dev>
In-Reply-To: <38332@nixpkgs.nixlore.dev>
References: <38332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38332#issuecomment-377938871
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog:

http://lists.gnu.org/archive/html/info-gnu/2018-04/msg00000.html

> * Noteworthy changes in release 4.5 (2018-03-31) [stable]
> 
> ** Bug fixes
> 
>   sed now fails when matching very long input lines (>2GB).
>   Before, sed would silently ignore the regex without indicating an
>   error. [Bug present at least since sed-3.02]
> 
>   sed no longer rejects comments and closing braces after y/// commands.
>   [Bug existed at least since sed-3.02]
> 
>   sed -E --posix no longer ignores special meaning of '+','?','|' .
>   [Bug introduced in the original implementation of --posix option in
>   v4.1a-5-gba68fb4]
> 
>   sed -i now creates selinux context based on the context of the symlink
>   instead of the symlink target. [Bug present since at least sed-4.2]
>   sed -i --follow-symlinks remains unchanged.
> 
>   sed now treats the sequence '\x5c' (ASCII 92, backslash) as literal
>   backslash character, not as an escape prefix character.
>   [Bug present since sed-3.02.80]
>   Old behavior:
>      $ echo z | sed -E 's/(z)/\x5c1/' # identical to 's/(z)/\1/'
>      z
>   New behavior:
>      $ echo z | sed -E 's/(z)/\x5c1/'
>      \1
