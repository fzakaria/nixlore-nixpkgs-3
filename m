From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bot comments are distracting
Date: Fri, 16 Mar 2018 22:45:27 +0000
Message-ID: <37181.c373864769@nixpkgs.nixlore.dev>
In-Reply-To: <37181@nixpkgs.nixlore.dev>
References: <37181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37181#issuecomment-373864769
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a hope to just use statuses with proper separation of blocking and nonblocking failures

This reminds me of the issue we used to have with Travis though: if one status "errors" then the whole PR fails. Here are the rules from GitHub:

```
Additionally, a combined state is returned. The state is one of:

failure if any of the contexts report as error or failure
pending if there are no statuses or a context is pending
success if the latest status for all contexts is success
```

From https://developer.github.com/v3/repos/statuses/

It seems kind of weird, but it looks like the only way a PR can have the "green checkmark" is when all checks succeed.
