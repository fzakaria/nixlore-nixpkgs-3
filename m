From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyter Notebook service
Date: Thu, 02 Feb 2017 11:58:46 +0000
Message-ID: <10713.c276938947@nixpkgs.nixlore.dev>
In-Reply-To: <10713@nixpkgs.nixlore.dev>
References: <10713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10713#issuecomment-276938947
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For each kernel we need
- a [connection file](https://jupyter-client.readthedocs.io/en/latest/kernels.html#connection-files)
- a [kernel spec](https://jupyter-client.readthedocs.io/en/latest/kernels.html#kernel-specs)

An example of a kernel spec is
```py
{
 "argv": ["python3", "-m", "IPython.kernel",
          "-f", "{connection_file}"],
 "display_name": "Python 3",
 "language": "python"
}
```
This contains
1. the connection file
2. A name for the kernel.
3. A language identifier.
4. Optionally an `env` attribute with additional environment variables.

An example of a connection file
```py
{
  "control_port": 50160,
  "shell_port": 57503,
  "transport": "tcp",
  "signature_scheme": "hmac-sha256",
  "stdin_port": 52597,
  "hb_port": 42540,
  "ip": "127.0.0.1",
  "iopub_port": 40885,
  "key": "a0436f6c-1916-498b-8eb9-e81ab9368e84"
}
```
`signature_scheme` and `key` are used to cryptographically sign messages. We shouldn't have the latter visible in the store.

The kernel spec and connection file we take over almost one on one.

```

services.jupyter = {
  notebook = pkgs.python3.pkgs.notebook;
  kernels = {
    "mypython3" = {
      language = "python3";
      argv = []; # Would be nice if we could simplify this one
      env = "";
      connection = {
        ...
      };
    };
  };

}


```
