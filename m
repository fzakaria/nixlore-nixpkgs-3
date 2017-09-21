From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixpkgs: poor mans doc blocks wip / rfc / etc
Date: Thu, 21 Sep 2017 11:21:32 +0000
Message-ID: <27394.c331127930@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394#issuecomment-331127930
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This might be a bigger debate, but I think there are two issues:

> the function description now takes a full page in my browser.

Frankly this doesn't seem very concerning to me. These function documents should probably be split out in to their own HTML pages anyway so as to not make the Nixpkgs manual massively long. I think a function's documentation shouldn't be held to an arbitrary length requirement.

## `I think that the latest changes go a bit too far in terms of verbosity, `

#### Anecdotally why I disagree

Based on feedback I've received, I'd ask you to reconsider. I guess it depends on who your audience is. Some of my team-members are novice Nix programmers and when shown simply:

> lists.findSingle — pred: (a -> Bool) -> default: a -> multiple: a -> [a] -> a

or

```
lists.findSingle =
  pred: # (a -> Bool)
  default: # a
  multiple: # a
  ; #=> a
```

balked.

Having the parameters explicitly broken out in a list with individual descriptions of their role made it much easier for them to understand and use the docs.

I'd ask you to reconsider who is needing these docs. Clearly it isn't the users we have _now_, we're all evidently happy enough to just go read `lib/*.nix`. I'd really like our docs to be thorough enough to pass to my coworkers and feel confident they'll be able to use them without needing me to do a 30 minute 1:1 to supplement them.

#### Syntactically why I disagree

> lists.findSingle — pred: (a -> Bool) -> default: a -> multiple: a -> [a] -> a

In this case the code isn't valid nix and requires readers to understand type signatures, a concept that Nix doesn't actually have. (As an aside, note the real type signature of findSingle is `(a -> Bool) -> b -> c -> [a] -> a|b|c`.)

or in this case:

```nix
lists.findSingle =
  pred: # (a -> Bool)
  default: # a
  multiple: # a
   #=> a
```

Which is _almost_ valid Nix, I think is not sufficient for docs aimed at all levels of Nix users.

That said, I really like this formatting for actual code!

```nix
{
  findSingle =
    /*
      Find the sole element in the list matching the specified
      predicate, returns `default' if no such element exists, or
      `multiple' if there are multiple matching elements.
    */
    pred:     # a -> Bool, the selecting function
    default:  # a, The default if pred never returns true
    multiple: # a, The value if pred returns true multiple times 
    list:     # [a], The list of values to search with pred
      let found = filter pred list; len = length found;
      in if len == 0 then default
        else if len != 1 then multiple
        else head found;
}
```
