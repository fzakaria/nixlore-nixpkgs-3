From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] virtualbox: discover extension packs at runtime
Date: Mon, 14 Oct 2019 20:01:18 +0000
Message-ID: <71127.c541889613@nixpkgs.nixlore.dev>
In-Reply-To: <71127@nixpkgs.nixlore.dev>
References: <71127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71127#issuecomment-541889613
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace It can still be secure if we are careful that both with and without the extension pack, the trusted wrapper always sets `VBOX_EXTPACK_DIR`. This way no matter what `VBOX_EXTPACK_DIR` is when calling the setuid program, it will be overwritten with the hardcoded value by wrapper.
