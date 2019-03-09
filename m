From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: introduce `foreach`, `combined` and `combined map` idioms
Date: Sat, 09 Mar 2019 15:32:49 +0000
Message-ID: <57091.c471189781@nixpkgs.nixlore.dev>
In-Reply-To: <57091@nixpkgs.nixlore.dev>
References: <57091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57091#issuecomment-471189781
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I found that most unreadable code is in script generators. And those use `concatMapStrings` and `concatMapStringsSep`, and exactly here is where code is :eyes: bleeding. An option to solve that problem is to replace usages with `flip concatMapStrings` and `flip (concatMapStringsSep "sep")`. I found many places where this was already written.

So yeah, all 4 forms do have separate names, and we can live with that... except that it still looks ugly to me.

Maybe I should change description, to make it more user-friendly:
```
/* `combined` concatenates collection to a string. If supplied with a separator
   and collection, it uses that separator. `combined map` is an idiom to concatenate
   collection, but apply a function to each element of collection (function is supplied
   in last argument).

      combined map collection (element:
         ...here element is converted to a string...
      )

  `combined "sep" map` is a variant of `combined map`, which uses separator "sep"
  for concatenations.
*/
```
I can split it into two functions `combine` (concatenate) and `combined map` (concat with flipped map). I'm also interested what others think about variadic arguments functions and semantics based on argument type.
