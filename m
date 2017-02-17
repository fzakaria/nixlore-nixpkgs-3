From: "mbrgm" <mbrgm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab cache directory
Date: Fri, 17 Feb 2017 07:12:42 +0000
Message-ID: <19828.c280572666@nixpkgs.nixlore.dev>
In-Reply-To: <19828@nixpkgs.nixlore.dev>
References: <19828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19828#issuecomment-280572666
X-GitHub-Login: mbrgm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fpletz I attached strace to the worker processes of the freshly started gitlab service, then loaded the sign in page. From that I could see the `utimensat()` syscall into the assets cache directory (first one was for the favicon as in @ElessarWebb's log from above). Maybe this helps with your debugging.

**EDIT:** I think the following error could also be handled when making the log dir writable by linking into the state dir via /run/gitlab/log proxy dir. It does not prevent gitlab from starting and logging works once the config file is parsed, but preventing this error in the first place would allow logging to work as it was designed, prevent the log level from unintentionally raising to WARN and remove an error from the service's stderr log, which could maybe pop up when parsing/processing the log.

```
Feb 16 23:05:06 mhost1 gitlab-pre-start[10990]: Rails Error: Unable to access log file. Please ensure that /nix/store/rpdxig4yx031yn6651q0krm4riiw7c6v-gitlab-8.16.3/share
/gitlab/log/production.log exists and is writable (ie, make it writable for user and group: chmod 0664 /nix/store/rpdxig4yx031yn6651q0krm4riiw7c6v-gitlab-8.16.3/share/git
lab/log/production.log). The log level has been raised to WARN and the output directed to STDERR until the problem is fixed.
```

**EDIT2**: @fpletz If you want to, I can send a PR implementing the preferred solutions for those issues. Then you'd only have to investigate why the error is not happening for you.
