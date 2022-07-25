From: "maxhaiduk" <maxhaiduk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack URL handler
Date: Mon, 25 Jul 2022 11:53:45 +0000
Message-ID: <18791.c1193952677@nixpkgs.nixlore.dev>
In-Reply-To: <18791@nixpkgs.nixlore.dev>
References: <18791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18791#issuecomment-1193952677
X-GitHub-Login: maxhaiduk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only workaround that helped me to log in to desktop slack on Manjaro Linux is: 
1. Add an argument logging to the xdg-open script
Paste it after the shebang of the script `which xdg-open`
`echo $1 > /some-log-file`
3. Press the button **Sign in to Slack** in the desktop app
4. Choose your workspace and press xdg-open
5. Go to the `some-log-file` and copy the URL
6. Run in the terminal
`xdg-open slack://TRB94HEAU/magic-login...`
