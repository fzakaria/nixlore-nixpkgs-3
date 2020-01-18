From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ms-python.python: fails to build as file not hosted
Date: Sat, 18 Jan 2020 02:41:45 +0000
Message-ID: <77341.c575858739@nixpkgs.nixlore.dev>
In-Reply-To: <77341@nixpkgs.nixlore.dev>
References: <77341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77341#issuecomment-575858739
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meh, @jonringer could you reopen? Unbelievably, 0.4.71 was hosted two days ago but no longer.

I wrote a script to check what's available:
```python
import requests

def check_url(url):
    request = requests.get(url)
    if request.status_code == 200:
        return True
    else:
        return False

for major in range(0,2):
    for minor in range(0,10):
        for patch in range(0,200):
            url = 'https://pvsc.azureedge.net/python-language-server-stable' \
                f'/Python-Language-Server-linux-x64.{major}.{minor}.{patch}.nupkg'
            if check_url(url):
                print(url)
```
https://pvsc.azureedge.net/python-language-server-stable/Python-Language-Server-linux-x64.0.1.80.nupkg
https://pvsc.azureedge.net/python-language-server-stable/Python-Language-Server-linux-x64.0.2.96.nupkg
https://pvsc.azureedge.net/python-language-server-stable/Python-Language-Server-linux-x64.0.3.76.nupkg
https://pvsc.azureedge.net/python-language-server-stable/Python-Language-Server-linux-x64.0.4.127.nupkg
https://pvsc.azureedge.net/python-language-server-stable/Python-Language-Server-linux-x64.0.5.10.nupkg
https://pvsc.azureedge.net/python-language-server-stable/Python-Language-Server-linux-x64.0.5.30.nupkg

It appears they host only latest for old versions, and two for current. So perhaps we switch to `0.4.127` for now..?
