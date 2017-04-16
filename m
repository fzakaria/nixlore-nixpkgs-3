From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-open: init at 1.3.0
Date: Sun, 16 Apr 2017 15:29:31 +0000
Message-ID: <24938.c294357586@nixpkgs.nixlore.dev>
In-Reply-To: <24938@nixpkgs.nixlore.dev>
References: <24938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24938#issuecomment-294357586
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 sure, it's a command I use regularly, I'll add myself as maintainer

@joachifm I think now I understand what you mean. You are right, I added `git` to ensure its availability, but the correct way to do it would be: 
```
  installPhase = ''
    mkdir -p $out/bin
    cp git-open $out/bin
    wrapProgram $out/bin/git-open \
      --prefix PATH ':' "${git}/bin"
  '';
```
Right? I'm new to NixOS, so if you see room for improvement, corrections are welcome.
