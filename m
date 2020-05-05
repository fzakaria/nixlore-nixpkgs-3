From: "mothsART" <mothsART@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gspeech: init at 0.9.2
Date: Tue, 05 May 2020 19:43:04 +0000
Message-ID: <86641.c624266772@nixpkgs.nixlore.dev>
In-Reply-To: <86641@nixpkgs.nixlore.dev>
References: <86641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86641#issuecomment-624266772
X-GitHub-Login: mothsART
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Confirmed, I can now build the project on NixOS with sandboxing enabled. ~Still I cannot run it,~ Binary runs, but fails. Is there some runtime dependencies I should have to test this?
>
> ```shell
> $ ./result/bin/gspeech
> Traceback (most recent call last):
>   File "/nix/store/2521np3363z8vzk8358lb3mcpsb1pxka-gSpeech-0.9.1/bin/..gspeech-wrapped-wrapped", line 9, in <module>
>     sys.exit(main())
>   File "/nix/store/2521np3363z8vzk8358lb3mcpsb1pxka-gSpeech-0.9.1/lib/python3.7/site-packages/speech/main.py", line 249, in main
>     pid.kill_if_already_exist(conf.app_name, conf.pid)
>   File "/nix/store/2521np3363z8vzk8358lb3mcpsb1pxka-gSpeech-0.9.1/lib/python3.7/site-packages/speech/pid.py", line 23, in kill_if_already_exist
>     with open(pid_path, 'w') as f:
> FileNotFoundError: [Errno 2] No such file or directory: '/home/eeva/.cache/gSpeech/gspeech.pid'
> ```
No problems with  runtime dependencies. An other application bug (on first launch) ; correction on 0.9.2 version.
Seems fine now.
