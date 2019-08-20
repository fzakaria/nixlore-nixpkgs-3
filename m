From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libv4l: disable building qt
Date: Tue, 20 Aug 2019 22:28:03 +0000
Message-ID: <67132.c523219465@nixpkgs.nixlore.dev>
In-Reply-To: <67132@nixpkgs.nixlore.dev>
References: <67132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67132#issuecomment-523219465
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it is not being added to `buildInputs` since we use `withUtils && withGUI`. It still enters the runtime closure for some reason.
