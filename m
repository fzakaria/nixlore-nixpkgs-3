From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Thu, 28 Nov 2019 21:28:16 +0000
Message-ID: <74242.r324460433@nixpkgs.nixlore.dev>
In-Reply-To: <74242@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#pullrequestreview-324460433
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm seeing you're doing a lot of 
```
preConfigurePhase = ...

confFixPhase = ..
```
and what you're actually doing here is patching the sources.

What you should instead should be doing, is is done frequently in many other expressions, is to use `postPatch`

example:
```
postPatch = ''
  patchShebangs autogen.sh
'';
```

Also note, you don't need the `./` because you're not executing anything.
