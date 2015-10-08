From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt5 multimediawidgets not working properly
Date: Thu, 08 Oct 2015 18:54:07 +0000
Message-ID: <10138.c146653083@nixpkgs.nixlore.dev>
In-Reply-To: <10138@nixpkgs.nixlore.dev>
References: <10138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10138#issuecomment-146653083
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't work on my GNOME system.

Adding some debug output:

```
$ GST_DEBUG="*:3" ./camera
...
GST_ELEMENT_FACTORY gstelementfactory.c:467:gst_element_factory_make: no such element factory "camerabin2"!
...
GST_ELEMENT_FACTORY gstelementfactory.c:467:gst_element_factory_make: no such element factory "xvimagesink"!
```

I guess it boils down to a missing plugin issue.
