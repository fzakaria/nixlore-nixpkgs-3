From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] speedometer: init at 2.8
Date: Tue, 09 Jan 2018 06:21:00 +0000
Message-ID: <33627.c356191532@nixpkgs.nixlore.dev>
In-Reply-To: <33627@nixpkgs.nixlore.dev>
References: <33627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33627#issuecomment-356191532
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `setup.py` is incorrect:
```
    35     'scripts': ['speedometer.py'],
    36     'entry_points': {
    37         'console_scripts': ['speedometer = speedometer:console'],},
```
They create a console script even though the file is already marked as to being installed as a script.
