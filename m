From: "jgeerds" <jgeerds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree doesn't support xorg-server 1.16
Date: Tue, 09 Dec 2014 17:07:15 +0000
Message-ID: <5266.c66318043@nixpkgs.nixlore.dev>
In-Reply-To: <5266@nixpkgs.nixlore.dev>
References: <5266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5266#issuecomment-66318043
X-GitHub-Login: jgeerds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric The new ATI driver doesn't work for me. I have to figure out whats wrong but I haven't much time today. Machine boots fine but `glxgears` throws this error:

```
$ glxgears 
X Error of failed request:  BadRequest (invalid request code or no such operation)
  Major opcode of failed request:  155 (GLX)
  Minor opcode of failed request:  19 (X_GLXQueryServerString)
  Serial number of failed request:  16
  Current serial number in output stream:  16
```

performance is horrible, so I don't think the driver is actually running. Probably we've to fix the builder
