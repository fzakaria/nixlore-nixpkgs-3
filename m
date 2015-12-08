From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Tue, 08 Dec 2015 21:33:21 +0000
Message-ID: <11557.c163024136@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-163024136
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could elaborate on how the copyright reassignment would work in such a case?

I’ll try to keep it short, since I know it’s boring stuff for most here and also I have to continue working on my thesis (which just happens to be about the [FLA](https://fsfe.org/activities/ftf/fla.en.html)).

The cleanest way would be to get everyone who contributes to sign an CAA [Copyright Assignment Agreement] or CLA [Copyright Licence Agreement] and have that as a requirement for the contributions to be accepted. That might prove tricky now that the community is already quite substantial, but it’s doable.

The main differences between a CLA and a CAA are:
- **breadth of assignment** – with a CAA you assign _all_ your rights to the entity (it can also be a private person, but it’s usually an NGO or company), which means that you the author/dev are left with no additional rights¹ other than the ones the general public gets from the outgoing licence; with a CLA you just agree under _which licence_ the contributions are to go into the repo (i.e. incoming licence) in order to be accepted (this needs to be either equal to the outgoing licence or at least be able to be re-licenced under the outgoing licence), which means that all authors/devs keep their rights;
- **flexibility for re-licencing**  – in case of a full CAA, the entity has full flexibility to _re-licence the code under a new licence_ if that’s needed (e.g. GPL-2.0 into AGPL-3.0+, MPL-1.0 into Apache-2.0 or even dual-licencing deals); with a CLA the entity can only change the outgoing licence to one that’s _downstream compatible_ with the the incoming one, or has to ask every single author to agree to the licence change. This is especially tricky if some authors are unavailable and/or dead;
- **litigation** – in many jurisdictions, it is a huge difference if you _go to court with an exclusive licence/full copyright_ (e.g. via CAA) you have a much much stronger case than with a non-exclusive licence (e.g. obtained via GPL or CLA). This is also the main reason why the [FSF asks for copyright assignments](https://www.gnu.org/licenses/why-assign.html).
- **risk of re-licencing** – the flip-side of the coin is that the authors/devs _risk that the entity changes the licence_ to something they don’t agree with (e.g. a proprietary licence);

To get rid of those those risks, the [FSFE](https://fsfe.org)² created a combination of a CAA with CLA elements, which is blended with a fiduciary (i.e. hard-core trust-based) contract and calls it the [Fiduciary Licence Agreement](https://fsfe.org/activities/ftf/fla.en.html). The idea there is that you assign all your copyright to the entity, but get all non-exclusive rights back – which means that you still get to do whatever you want with your own code, while the entity has the right to change the licence and the power to litigate if needed. To balance that out, the FLA obliges the entity that it _has_ to publish the code under a Free Software licence – KDE e.V.’s FLA for example includes a Fiduciary Relicencing Policy which proscribes under which licences KDE e.V. is allowed to licence KDE software and the board can only change that with the same majority as its statutes. If the entity fails to do so, the author can claim breach of trust and therefore the (fiduciary) contract and trigger and automatic re-assignement back to them. This is a pretty powerful fail-safe.

Apart from the [FLA](https://fsfe.org/activities/ftf/fla.en.html), it is also worth mentioning [ContributorAgreements.org](http://contributoragreements.org), which includes a lot of info as well as a pretty simple and useful CLA/CAA chooser/generator. I haven’t had as much experience with it as with the FLA, so I can’t comment on its quality yet, but on a first glance I see several of the good features borrowed from the FLA. (It’s on my ToDo for the next few days or weeks to read it more properly though.)

As for how to do it, I recently noticed that GitHub also has a [CLA assistant](https://cla-assistant.io/) connector, which might simplify and automate things a bit as well. I haven’t tested it out properly yet.

> Also, what would happen in countries like Germany where afaik you cannot relinquish your copyright?

With CLA that’s not an issue, since you’re assigning a non-exclusive licence anyway.

With CAA that’s an issue, since under many legislations (e.g. most civil law countries/continental European) you cannot assign your full copyright, but only an exclusive licence. The FLA (and some others) solve this by defining that in case you cannot assign full copyright, you assign a very broad exclusive licence.

e.g. in the FLA it says:

> (1) [Author] assigns to [Entity] the Copyright in computer programs and other copyrightable material world-wide, or in countries where such an assignment is not possible, grants an exclusive licence, including, inter alia:
> 1. the right to reproduce in original or modified form;
> 2. the right to redistribute in original or modified form;
> 3. the right of making available in data networks, in particular via the Internet, as well as
> by providing downloads, in original or modified form;
> 4. the right to authorize third parties to make derivative works of the Software, or to work
> on and commit changes or perform this conduct themselves.
> 
> (2) Beneficiary’s moral or personal rights remain unaffected by this Agreement.

As a side-note: in any case in civil law jurisdictions you keep your moral rights, so you have to be listed as author regardless.

—
1: It’s a bit more complex then that, but this is good enough here.
2: Disclaimer: I work for FSFE as their Legal Coordinator.
