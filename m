From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing service doesn't work with default settings
Date: Wed, 30 Mar 2016 22:30:46 +0000
Message-ID: <14304.c203667936@nixpkgs.nixlore.dev>
In-Reply-To: <14304@nixpkgs.nixlore.dev>
References: <14304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14304#issuecomment-203667936
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj you'd add the appropriate entries to `users.users` and `users.groups`, then perhaps enforce ownership in the `preStart` service hook. It is common to only create the user if it matches the service default (e.g., "syncthing").
