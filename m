From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtkit: add patch from debian to remove ControlGroup stanza
Date: Wed, 05 Oct 2016 10:20:17 +0000
Message-ID: <19250.c251637066@nixpkgs.nixlore.dev>
In-Reply-To: <19250@nixpkgs.nixlore.dev>
References: <19250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19250#issuecomment-251637066
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I missed to provide context, this patch was meant to be for http://git.0pointer.net/rtkit.git/

On 2016-10-05 12:17, Jörg Thalheim wrote:

> Or would be `CPUAccounting=no` a better solution?
> 
> On 2016-10-05 12:11, Jörg Thalheim wrote:
> 
> > Systemd >= 205 do not have this directive anymore.
> > 
> > ## Signed-off-by: Jörg Thalheim joerg@higgsboson.tk
> > 
> >  rtkit-daemon.service.in | 4 ----
> >  1 file changed, 4 deletions(-)
> > 
> > diff --git a/rtkit-daemon.service.in b/rtkit-daemon.service.in
> > index 3dfefa6..d0dc786 100644
> > --- a/rtkit-daemon.service.in
> > +++ b/rtkit-daemon.service.in
> > @@ -27,9 +27,5 @@ CapabilityBoundingSet=CAP_SYS_NICE CAP_DAC_READ_SEARCH CAP_SYS_PTRACE CAP_SYS_CH
> >  PrivateTmp=yes
> >  PrivateNetwork=yes
> > -# Work around the fact that the Linux currently doesn't assign any RT
> > -# budget to CPU control groups that have none configured explicitly
> > 
> > ## -ControlGroup=cpu:/
> > 
> >  [Install]
> >  WantedBy=graphical.target
