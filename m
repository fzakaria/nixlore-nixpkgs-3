From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VLC media player 2.2.8 Vulnerable to Arbitrary Code Execution (CVE-2018-11529)
Date: Thu, 12 Jul 2018 21:32:10 +0000
Message-ID: <43307.c404657402@nixpkgs.nixlore.dev>
In-Reply-To: <43307@nixpkgs.nixlore.dev>
References: <43307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43307#issuecomment-404657402
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think any media player when started with a single file or folder as an argument should run via a separate account with no access to any files in the users homedir.

So, `vlc myfile.avi` when opening a new folder shows no files at all, but plays the myfile.avi media. 

OTOH, `vlc` will have access to everything as is the case now. This change alone reduces the attack surface by an enormous amount. 

Updating to the latest version is just a way to mitigate some risk, which is better than distributing known to be insecure versions. In reality, I think everyone can agree that VLC/MPlayer all are flawed by design regarding security. Doing something like I suggested is the least of what I would expect a proper IT department to implement in a corporate environment.
