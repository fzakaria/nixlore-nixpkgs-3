From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Our `element-desktop` is not built with encrypted chat search support
Date: Sat, 13 Feb 2021 05:09:54 +0000
Message-ID: <87752.c778564934@nixpkgs.nixlore.dev>
In-Reply-To: <87752@nixpkgs.nixlore.dev>
References: <87752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87752#issuecomment-778564934
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out to be much more complicated, because the cargo build of seshat-node-native calls `npm install`, so we have multiple layers of npm calling yarn calling cargo calling npm. With lots of things being downloaded and executed. It's a huge shitshow.
