From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra evals of nixpkgs:trunk fail (heap size error)
Date: Fri, 10 Aug 2018 12:23:13 +0000
Message-ID: <44354.c412066389@nixpkgs.nixlore.dev>
In-Reply-To: <44354@nixpkgs.nixlore.dev>
References: <44354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44354#issuecomment-412066389
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest failure looks different, though:

```
hydra-eval-jobs returned signal -1:
trace: warning: You don't have `system.stateVersion` explicitly set. Expect things to break.
trace: warning: You don't have `system.stateVersion` explicitly set. Expect things to break.
timeout
```

That looks like it might be coming from `hydra-eval-jobset`, if I'm not reading the perl completely wrong:

```
    (my $res, my $jobsJSON, my $stderr) = captureStdoutStderr(21600, @cmd);
    die "$evaluator returned " . ($res & 127 ? "signal $res" : "exit code " . ($res >> 8))
        . ":\n" . ($stderr ? decode("utf-8", $stderr) : "(no output)\n")
        if $res;
```
