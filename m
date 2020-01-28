From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] users-groups: add skel support via environment.etc.skel
Date: Tue, 28 Jan 2020 22:48:28 +0000
Message-ID: <78648.c579503837@nixpkgs.nixlore.dev>
In-Reply-To: <78648@nixpkgs.nixlore.dev>
References: <78648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78648#issuecomment-579503837
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm wondering why it was never included in the first place.

The other PR https://github.com/NixOS/nixpkgs/pull/41858 was rejected because nixOS shouldn't manage the homedir.

Note that the backbone of the idea for that PR was what home-manager does today.

This PR is entirely different and adds a way to initialize the homedir once and then leave it be, so no managing, making it more similar to `services.postgresql.initialScript`
