From: "janaakhterov" <janaakhterov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install polybar with i3 support using `--arg i3Support`
Date: Mon, 20 May 2019 19:11:54 +0000
Message-ID: <61724.c494114596@nixpkgs.nixlore.dev>
In-Reply-To: <61724@nixpkgs.nixlore.dev>
References: <61724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61724#issuecomment-494114596
X-GitHub-Login: janaakhterov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emmanuelrosa The reason I didn't override the `i3` variable is because of this ```
optional packages-- override the variables ending in 'Support' to enable or
disable modules``` which is written inside the `polybar/default.nix` However, what should I override `i3` with? I'm not really sure what should go there to be honest.

@alexarice The result I got after running that command is ```error: getting status of '/home/daniel/default.nix': No such file or directory```. So, I cd'd into the store for polybar and reran the command which got me this output ```error: cannot auto-call a function that has an argument without a default value ('cairo')```

Edit: @emanueleperuffo I went into the `default.nix` file for polybar and changed `i3Support ? false` to `i3Support ? true` and kept everything else the same. Rebuilding polybar without any options `nix-env -i polybar` installs with i3. From these results it seems even more so that I shouldn't need to set the `i3 ? null` variable.
