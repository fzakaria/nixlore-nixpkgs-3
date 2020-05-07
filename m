From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ulauncher: 5.7.3 -> 5.7.5
Date: Thu, 07 May 2020 14:49:55 +0000
Message-ID: <86995.c625302430@nixpkgs.nixlore.dev>
In-Reply-To: <86995@nixpkgs.nixlore.dev>
References: <86995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86995#issuecomment-625302430
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2020-05-07 07:49:24,670 | ERROR | ulauncher: except_hook() | Uncaught exception
Traceback (most recent call last):
  File "/nix/store/m89m6hwfda5bvanwr16qcgg9kxv66wkr-ulauncher-5.7.5/lib/python3.7/site-packages/ulauncher/config.py", line 68, in get_data_path
    return paths[0]
IndexError: list index out of range

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/m89m6hwfda5bvanwr16qcgg9kxv66wkr-ulauncher-5.7.5/bin/..ulauncher-wrapped-wrapped", line 29, in <module>
    main()
  File "/nix/store/m89m6hwfda5bvanwr16qcgg9kxv66wkr-ulauncher-5.7.5/lib/python3.7/site-packages/ulauncher/main.py", line 128, in main
    window = UlauncherWindow.get_instance()
  File "/nix/store/m89m6hwfda5bvanwr16qcgg9kxv66wkr-ulauncher-5.7.5/lib/python3.7/site-packages/ulauncher/utils/decorator/singleton.py", line 19, in wrapper
    instance = fn(*args, **kwargs)
  File "/nix/store/m89m6hwfda5bvanwr16qcgg9kxv66wkr-ulauncher-5.7.5/lib/python3.7/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 55, in get_instance
    return cls()
  File "/nix/store/m89m6hwfda5bvanwr16qcgg9kxv66wkr-ulauncher-5.7.5/lib/python3.7/site-packages/ulauncher/ui/windows/UlauncherWindow.py", line 63, in __new__
    builder = Builder.new_from_file('UlauncherWindow')
  File "/nix/store/m89m6hwfda5bvanwr16qcgg9kxv66wkr-ulauncher-5.7.5/lib/python3.7/site-packages/ulauncher/ui/windows/Builder.py", line 47, in new_from_file
    ui_filename = get_data_file('ui', '%s.ui' % (builder_file_name,))
  File "/nix/store/m89m6hwfda5bvanwr16qcgg9kxv66wkr-ulauncher-5.7.5/lib/python3.7/site-packages/ulauncher/config.py", line 42, in get_data_file
    return os.path.join(get_data_path(), *path_segments)
  File "/nix/store/m89m6hwfda5bvanwr16qcgg9kxv66wkr-ulauncher-5.7.5/lib/python3.7/site-packages/ulauncher/config.py", line 70, in get_data_path
    raise ProjectPathNotFoundError()
ulauncher.config.ProjectPathNotFoundError
```
Is there something I need to do to set up ulauncher to test it?
