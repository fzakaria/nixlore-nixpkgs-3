From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: octave cannot read image (imread)
Date: Thu, 21 May 2020 08:27:48 +0000
Message-ID: <54929.c631958444@nixpkgs.nixlore.dev>
In-Reply-To: <54929@nixpkgs.nixlore.dev>
References: <54929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54929#issuecomment-631958444
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Octave has been through some changes since the issue was created and graphicsmagick is in the `buildInputs` of the default build. So this works for me now:

```
octave --eval 'imread("me.jpg");'
```

I do get a warning though:

```
warning: your version of GraphicsMagick limits images to 8 bits per pixel
```

I'm not sure why is that, as we are using the latest GraphicsMagick but anyway that's a topic for a different issue which I hope to remember to test on the next update. I'm closing, reopen if you my observation is incorrect.
