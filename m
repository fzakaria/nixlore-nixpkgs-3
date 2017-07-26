From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ld-wrapper: Optimize expanding rpath
Date: Wed, 26 Jul 2017 19:47:38 +0000
Message-ID: <27657.c318161946@nixpkgs.nixlore.dev>
In-Reply-To: <27657@nixpkgs.nixlore.dev>
References: <27657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27657#issuecomment-318161946
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have replaced
```
                addToRPath "$dir"
                break
```
with
```
                addToRPath "$dir"
                libs["$file"]=
```
because we do not want to add a directory for a library provided by a previous directory. `addToRPath` prevents duplicates. `libs["$file"]=` is instantaneous, whereas `unset libs["$file"]` takes noticeable time.
