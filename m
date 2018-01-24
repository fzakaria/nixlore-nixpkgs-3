From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: chrome remote desktop
Date: Wed, 24 Jan 2018 20:46:45 +0000
Message-ID: <34084.c360267871@nixpkgs.nixlore.dev>
In-Reply-To: <34084@nixpkgs.nixlore.dev>
References: <34084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34084#issuecomment-360267871
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![image](https://user-images.githubusercontent.com/18467667/35356081-6555f8ce-0160-11e8-8df3-08ac604a16d7.png)
This is now what I'm stuck at. The python script `chrome-remote-desktop` tries to launch `user-session` from its own script dir:
```python3
USER_SESSION_PATH = os.path.join(SCRIPT_DIR, "user-session")
```
Of course there is no good functional way to overwrite the file with suid. How to solve the problem? One solution I see is to write the location of a wrapped `user-session` to `/etc/chrome-remote-desktop-user-session` and then `substituteInPlace`.
