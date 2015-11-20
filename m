From: "spwhitt" <spwhitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bumblebee bash completion: have: command not found
Date: Fri, 20 Nov 2015 23:41:22 +0000
Message-ID: <10936.c158559173@nixpkgs.nixlore.dev>
In-Reply-To: <10936@nixpkgs.nixlore.dev>
References: <10936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10936#issuecomment-158559173
X-GitHub-Login: spwhitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the deal is here, but I believe the `command-not-found` output is a symptom and not a cause, so this is not related to that PR. `have` has not been removed (though it is deprecated), `bash_completion` does define it:

```
# Backwards compatibility for compat completions that use have().
# @deprecated should no longer be used; generally not needed with dynamically
#             loaded completions, and _have is suitable for runtime use.
have()
{
    unset -v have
    _have $1 && have=yes
}
```

So the question is: given that `have` is defined in `bash_completion` and `bash_completion` has been sourced, what is causing bash to think it's missing?
