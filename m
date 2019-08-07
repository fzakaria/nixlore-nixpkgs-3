From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.runway-python: init at 0.3.2
Date: Wed, 07 Aug 2019 14:40:54 +0000
Message-ID: <65696.c519127597@nixpkgs.nixlore.dev>
In-Reply-To: <65696@nixpkgs.nixlore.dev>
References: <65696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65696#issuecomment-519127597
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam Mario, do you mind glancing at this darwin build error? The documentation says it supports darwin, after quick chat w/ @worldofpeace we think it might be a regression.

The failed build is at https://logs.nix.ci/?key=nixos/nixpkgs.65696&attempt_id=66e99441-4b95-449d-888b-eefdb6ca45ae for ``python3.7-runway-python``.
```

==================================== ERRORS ====================================
__________________ ERROR collecting tests/test_pytest_mpl.py ___________________
tests/test_pytest_mpl.py:8: in <module>
    import matplotlib.pyplot as plt
/nix/store/adndhy42521sk90w8kkc03vjq3wxxffq-python2.7-matplotlib-2.2.3/lib/python2.7/site-packages/matplotlib/pyplot.py:115: in <module>
    _backend_mod, new_figure_manager, draw_if_interactive, _show = pylab_setup()
/nix/store/adndhy42521sk90w8kkc03vjq3wxxffq-python2.7-matplotlib-2.2.3/lib/python2.7/site-packages/matplotlib/backends/__init__.py:62: in pylab_setup
    [backend_name], 0)
/nix/store/adndhy42521sk90w8kkc03vjq3wxxffq-python2.7-matplotlib-2.2.3/lib/python2.7/site-packages/matplotlib/backends/backend_macosx.py:17: in <module>
    from matplotlib.backends import _macosx
E   RuntimeError: Python is not installed as a framework. The Mac OS X backend will not be able to function correctly if Python is not installed as a framework. See the Python documentation for more information on installing Python as a framework on Mac OS X. Please either reinstall Python as a framework, or try one of the other backends. If you are using (Ana)Conda please install python.app and replace the use of 'python' with 'pythonw'. See 'Working with Matplotlib on OSX' in the Matplotlib FAQ for more information.
------------------------------- Captured stderr --------------------------------
_RegisterApplication(), FAILED TO establish the default connection to the WindowServer, _CGSDefaultConnection() is NULL.
!!!!!!!!!!!!!!!!!!! Interrupted: 1 errors during collection !!!!!!!!!!!!!!!!!!!!
=========================== 1 error in 2.49 seconds ============================
```
Runtime import error is at https://github.com/matplotlib/matplotlib/blob/652478d0148187b5a2e2cb1adfa93f62be97b57f/src/_macosx.m for function ``verify_framework``.
