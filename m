From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/system-config-printer: init
Date: Tue, 27 Aug 2019 22:44:43 +0000
Message-ID: <67585.c525511937@nixpkgs.nixlore.dev>
In-Reply-To: <67585@nixpkgs.nixlore.dev>
References: <67585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67585#issuecomment-525511937
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer What do you think about adding this polkit rule for cups?
```
polkit.addRule(function(action, subject) { 
    if (action.id == "org.opensuse.cupspkhelper.mechanism.all-edit" && 
        subject.isInGroup("wheel")){ 
        return polkit.Result.YES; 
    } 
});
```

Currently wheel users have to authenticate to add a printer (not to mention an old issue everyone dislikes). Not sure what others distros have done.
