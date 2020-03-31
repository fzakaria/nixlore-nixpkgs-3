From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.wolframclient: init at 1.1.2
Date: Tue, 31 Mar 2020 20:33:52 +0000
Message-ID: <83892.r385083065@nixpkgs.nixlore.dev>
In-Reply-To: <83892@nixpkgs.nixlore.dev>
References: <83892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83892#pullrequestreview-385083065
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this actually runs, I got the tests going using `pytestCheckHook`
```
self = <[AttributeError("'WolframKernelController' object has no attribute '_state_lock'") raised in repr()] WolframKernelController object at 0x7ffff5867d50>
kernel = None, initfile = None, consumer = None, kernel_loglevel = 20
stdin = -1, stdout = -1, stderr = -1, kwargs = {}

    def __init__(
        self,
        kernel=None,
        initfile=None,
        consumer=None,
        kernel_loglevel=logging.NOTSET,
        stdin=PIPE,
        stdout=PIPE,
        stderr=PIPE,
        **kwargs
    ):
        self.id = _thread_counter()
        super().__init__(name="wolfram-kernel-%i" % self.id)

        self.kernel = kernel or self.default_kernel_path()

        if self.kernel:

            if not os.isfile(self.kernel):
                raise WolframKernelException("Kernel not found at %s." % self.kernel)

            if not os.access(self.kernel, os.X_OK):
                raise WolframKernelException("Cannot execute kernel %s." % self.kernel)

        else:
            raise WolframKernelException(
>               "Cannot locate a kernel automatically. Please provide an explicit kernel path."
            )
E           wolframclient.exception.WolframKernelException: Cannot locate a kernel automatically. Please provide an explicit kernel path.
```
