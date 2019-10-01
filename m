From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pympress: init at 1.2.0
Date: Tue, 01 Oct 2019 20:00:16 +0000
Message-ID: <62137.c537204102@nixpkgs.nixlore.dev>
In-Reply-To: <62137@nixpkgs.nixlore.dev>
References: <62137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62137#issuecomment-537204102
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased. I think the issue is per https://github.com/NixOS/nixpkgs/pull/62137/files#r289532543. Turns out find_library is basically broken (intentionally) in NixOS https://github.com/NixOS/nixpkgs/pull/27751, so source patching is only way to go. I'm trying to do this with the following line:
```
patchPhase = ''
    substituteInPlace "vlc.py" \ 
      --replace "p = find_library('vlc')" 'p = "'' + vlc + ''/include/lib/libvlc.so.5"'
    '';
```

But this gives: `substituteStream(): ERROR: Invalid command line argument:`. Any tips?

Edit: I also tried ` substituteInPlace "vlc.py" --replace "p = find_library('vlc')" "p = \"\''${vlc}/include/lib/libvlc.so.5\""`
