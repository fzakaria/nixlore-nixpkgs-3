From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rednotebook: 2.8 -> 2.10
Date: Wed, 03 Apr 2019 19:58:53 +0000
Message-ID: <58869.r222422287@nixpkgs.nixlore.dev>
In-Reply-To: <58869@nixpkgs.nixlore.dev>
References: <58869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58869#pullrequestreview-222422287
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Crashes with the following error message:
```
Traceback (most recent call last):
  File "/nix/store/mdmx0l4v4djmy8y2fvkl83ymjsishcbc-rednotebook-2.10/bin/.rednotebook-wrapped", line 7, in <module>
    import journal
ModuleNotFoundError: No module named 'journal'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/mdmx0l4v4djmy8y2fvkl83ymjsishcbc-rednotebook-2.10/bin/.rednotebook-wrapped", line 12, in <module>
    import rednotebook.journal
  File "/nix/store/mdmx0l4v4djmy8y2fvkl83ymjsishcbc-rednotebook-2.10/lib/python3.7/site-packages/rednotebook/journal.py", line 43, in <module>
    gi.require_version("Gtk", "3.0")
  File "/nix/store/bncy9d114kp08ln751f89qvgb674j6qf-python3.7-pygobject-3.30.4/lib/python3.7/site-packages/gi/__init__.py", line 129, in require_version
    raise ValueError('Namespace %s not available' % namespace)
ValueError: Namespace Gtk not available

```
