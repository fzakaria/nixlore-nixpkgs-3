From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geant4 derivations cannot be built in a sandbox
Date: Mon, 07 May 2018 21:50:12 +0000
Message-ID: <39766.c387217875@nixpkgs.nixlore.dev>
In-Reply-To: <39766@nixpkgs.nixlore.dev>
References: <39766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39766#issuecomment-387217875
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree. Current ```installData``` is just impure. I think the nix way to do this is to not download these data files before building geant (I assume it builds without any data files present). Then the data files should come with separate derivations with ```setupHook``` pointing to a script like:
```
@name@ () {
  export G4NEUTRONHPDATA="@out@"
}

postHooks+=(@name@)
```
So user would just put in their shell ```geant4.v10_4_1```  (built on hydra), ```geant4.v10_4_1.data.G4NEUTRONHPDATA```, ```geant4.v10_4_1.data.G4XXXDATA```, etc as needed
**edit:** this is how its implemented for ```lhapdf```
