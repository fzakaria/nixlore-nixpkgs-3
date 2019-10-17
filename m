From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Thu, 17 Oct 2019 22:20:55 +0000
Message-ID: <71248.c543385581@nixpkgs.nixlore.dev>
In-Reply-To: <71248@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#issuecomment-543385581
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, one more thing: the `bin` directory of the result contains a script called `phik_trial` which seems to be the way to run the tests, but I don't know how to get it to work and we don't really want it installed anyway (ideally it could be run in the checkPhase or something). You could add a
```
postInstall = ''
  rm -r $out/bin
'';
```
to remove it.
