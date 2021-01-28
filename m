From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using bundlerEnv with the gem kubeclient fails with a NameError
Date: Thu, 28 Jan 2021 00:29:37 +0000
Message-ID: <83442.c768669544@nixpkgs.nixlore.dev>
In-Reply-To: <83442@nixpkgs.nixlore.dev>
References: <83442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83442#issuecomment-768669544
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this is the issue I think it is, it can also be solved by copying all gemfiles instead of symlinking them. Which is also suboptimal but better than monkeypatching. With `bundlerEnv` you can do this by passing `copyGemFiles = true`. Unfortunately if you use `bundlerApp` there's no current parameter for this.
