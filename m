From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] vscode-extensions.ms-python.python: 2019.6.24221 -> 2019.8.29288
Date: Thu, 15 Aug 2019 13:29:18 +0000
Message-ID: <66501.c521640854@nixpkgs.nixlore.dev>
In-Reply-To: <66501@nixpkgs.nixlore.dev>
References: <66501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66501#issuecomment-521640854
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I can't build it. Probably a network problem:
```
$ nix-prefetch-url https://pvsc.azureedge.net/python-language-server-stable/Python-Language-Server-linux-x64.0.3.43.nupkg
warning: unable to download 'https://pvsc.azureedge.net/python-language-server-stable/Python-Language-Server-linux-x64.0.3.43.nupkg': HTTP error 200 (curl error: Failure when receiving data from the peer); retrying in 284 ms
warning: unable to download 'https://pvsc.azureedge.net/python-language-server-stable/Python-Language-Server-linux-x64.0.3.43.nupkg': HTTP error 200 (curl error: Failure when receiving data from the peer); retrying in 529 ms
^Cerror: download of 'https://pvsc.azureedge.net/python-language-server-stable/Python-Language-Server-linux-x64.0.3.43.nupkg' was interrupted

[nix-shell:~/dev/nixpkgs]$ curl -LO https://pvsc.azureedge.net/python-language-server-stable/Python-Language-Server-linux-x64.0.3.43.nupkg
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  1 29.4M    1  498k    0     0   115k      0  0:04:21  0:00:04  0:04:17  115k
curl: (56) OpenSSL SSL_read: SSL_ERROR_SYSCALL, errno 104
```
`curl` works when trying several times, but Nix can't download that blob. Is it possible to replace the source of language server to https://github.com/microsoft/python-language-server?
