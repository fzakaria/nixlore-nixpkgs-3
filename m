From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FOSS music trackers packaging effort
Date: Wed, 23 Jun 2021 11:39:36 +0000
Message-ID: <81815.c866763206@nixpkgs.nixlore.dev>
In-Reply-To: <81815@nixpkgs.nixlore.dev>
References: <81815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81815#issuecomment-866763206
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, nice job!

> AdlibTracker2

I also tried building it but gave up shortly after. Does the cross32 makefile help?

---

> 1tracker

I tried stracing it and it looks like it's missing some files: `$out/lib/1tracker/engines/{test.1te,list,hash}`.

If you add `test.1te` (even just by copying one of the other engines) it starts, but fails if you try to select a different engine.

If you write the list of engines in the `list` file, the selection works and you can make some sounds. I have yet to figure out the specific format though. I tried one filename per line and only the first entry seems to work.

I have no idea what the `hash` file does.

EDIT:
By looking at the readme, it seems like those files are caches, which explains the error
EDIT2:
yup. when running it from a writable directory, I get "updating engines"... and apparently better graphics too?!?
EDIT3:
okay, the cache files are a biit more complicated than I thought: 
[list.txt](https://github.com/NixOS/nixpkgs/files/6701530/list.txt)
[hash.txt](https://github.com/NixOS/nixpkgs/files/6701531/hash.txt)

EDIT4, screenshots: 

In the store:
![2021-06-23-135844_1366x768_scrot](https://user-images.githubusercontent.com/8182846/123092888-7dd0b480-d41a-11eb-80ef-4e830379915e.png)


In the writable src directory: 
![2021-06-23-135556_1366x768_scrot](https://user-images.githubusercontent.com/8182846/123092583-2b8f9380-d41a-11eb-84a7-b2ba9746a27a.png)
![2021-06-23-135601_1366x768_scrot](https://user-images.githubusercontent.com/8182846/123092586-2c282a00-d41a-11eb-9ebd-ff737757be31.png)

the different graphics are probabaly caused by `1tracker.cfg`
