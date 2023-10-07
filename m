From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd user-units can't be easily enabled/disabled per user
Date: Sat, 07 Oct 2023 19:44:54 +0000
Message-ID: <21460.c1751803548@nixpkgs.nixlore.dev>
In-Reply-To: <21460@nixpkgs.nixlore.dev>
References: <21460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21460#issuecomment-1751803548
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT this is still relevant?

The UX of defining an auto-enable and auto-start user service could be improved. Maybe we could add an optional `wantedByFor` that works like this:

```
wantedByFor = [ "default.target" ]  [ "user1" "user2" ];
```

The submodule logic would then override `wantedBy` with `wantedByFor` if specified, and apply accordingly.

Or, alternatively have an `installFor [ "user1" "user2" ]` that takes a list of user names and/or maybe the special keywords (as string) `systemUsers` or `normalUsers`
