From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing documentation of fetchpatch
Date: Thu, 10 Jun 2021 05:39:03 +0000
Message-ID: <48569.c858319810@nixpkgs.nixlore.dev>
In-Reply-To: <48569@nixpkgs.nixlore.dev>
References: <48569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48569#issuecomment-858319810
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what we have currently documented, in https://github.com/NixOS/nixpkgs/blob/c7b3272ca9541392c73525967a5bffd2f08965d2/doc/contributing/coding-conventions.chapter.md#L529-L537 :

```md
If a patch is available online but does not cleanly apply, it can be modified in some fixed ways by using additional optional arguments for `fetchpatch`:

- `stripLen`: Remove the first `stripLen` components of pathnames in the patch.
- `extraPrefix`: Prefix pathnames by this string.
- `excludes`: Exclude files matching this pattern.
- `includes`: Include only files matching this pattern.
- `revert`: Revert the patch.

Note that because the checksum is computed after applying these effects, using or modifying these arguments will have no effect unless the `sha256` argument is changed as well.
```

It seems that the options are documented now, only the detail that if `includes` is used, it is handled before `stripLen`? I didn't quiet understand what you tried to explain @nh2.
