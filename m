From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] New Package: Google Cloud SDK
Date: Wed, 22 Oct 2014 18:46:10 +0000
Message-ID: <4528.c60134625@nixpkgs.nixlore.dev>
In-Reply-To: <4528@nixpkgs.nixlore.dev>
References: <4528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4528#issuecomment-60134625
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After fixing the SHA256:
```
Traceback (most recent call last):
  File "bin/bootstrapping/install.py", line 368, in <module>
    main()
  File "bin/bootstrapping/install.py", line 347, in main
    pargs.additional_components)
  File "bin/bootstrapping/install.py", line 310, in Install
    components = InstallComponents(to_install)
  File "bin/bootstrapping/install.py", line 332, in InstallComponents
    components.update(component_ids=component_ids, allow_no_backup=True)
  File "/tmp/nix-build-google-cloud-sdk.drv-0/google-cloud-sdk/bin/bootstrapping/../../lib/googlecloudsdk/calliope/frontend.py", line 235, in __call__
    post_run_hooks=None, kwargs=kwargs)
  File "/tmp/nix-build-google-cloud-sdk.drv-0/google-cloud-sdk/bin/bootstrapping/../../lib/googlecloudsdk/calliope/frontend.py", line 274, in _Execute
    pre_run_hooks=pre_run_hooks, post_run_hooks=post_run_hooks)
  File "/tmp/nix-build-google-cloud-sdk.drv-0/google-cloud-sdk/bin/bootstrapping/../../lib/googlecloudsdk/calliope/backend.py", line 882, in Run
    result = command_instance.Run(args)
  File "/tmp/nix-build-google-cloud-sdk.drv-0/google-cloud-sdk/lib/googlecloudsdk/gcloud/sdktools/components/update.py", line 65, in Run
    args.component_ids, allow_no_backup=args.allow_no_backup)
  File "/tmp/nix-build-google-cloud-sdk.drv-0/google-cloud-sdk/bin/bootstrapping/../../lib/googlecloudsdk/core/updater/update_manager.py", line 407, in Update
    install_state, diff = self._GetStateAndDiff()
  File "/tmp/nix-build-google-cloud-sdk.drv-0/google-cloud-sdk/bin/bootstrapping/../../lib/googlecloudsdk/core/updater/update_manager.py", line 211, in _GetStateAndDiff
    latest_snapshot = self._GetLatestSnapshot()
  File "/tmp/nix-build-google-cloud-sdk.drv-0/google-cloud-sdk/bin/bootstrapping/../../lib/googlecloudsdk/core/updater/update_manager.py", line 207, in _GetLatestSnapshot
    return snapshots.ComponentSnapshot.FromURLs(*self.__url.split(','))
  File "/tmp/nix-build-google-cloud-sdk.drv-0/google-cloud-sdk/bin/bootstrapping/../../lib/googlecloudsdk/core/updater/snapshots.py", line 123, in FromURLs
    for url in urls]
  File "/tmp/nix-build-google-cloud-sdk.drv-0/google-cloud-sdk/bin/bootstrapping/../../lib/googlecloudsdk/core/updater/snapshots.py", line 153, in _DictFromURL
    raise URLFetchError(extra_repo=extra_repo)
googlecloudsdk.core.updater.snapshots.URLFetchError: Failed to fetch component listing from server. Check your network settings and try again.
```
