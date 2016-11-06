From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volnoti: init at git-2019-09-26
Date: Sun, 06 Nov 2016 09:26:40 +0000
Message-ID: <20175.c258669343@nixpkgs.nixlore.dev>
In-Reply-To: <20175@nixpkgs.nixlore.dev>
References: <20175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20175#issuecomment-258669343
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan Sorry! Forgot that you also need to add `wrapGAppsHook` to the native build inputs, otherwise the `librsvg` library won't be visible to GTK. I tried building with these two additional dependencies and it seems to start OK and using `volnoti-show` shows the volume display.
