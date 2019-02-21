From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Prometheus 2 service in parallel with 1.x version
Date: Thu, 21 Feb 2019 19:18:31 +0000
Message-ID: <49802.c466129875@nixpkgs.nixlore.dev>
In-Reply-To: <49802@nixpkgs.nixlore.dev>
References: <49802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49802#issuecomment-466129875
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>>>>> "Brian" == Brian Olsen <notifications@github.com> writes:

    Brian> @azazel75 I may have missunderstod how the exporters work but let me try and explain my point better with my understanding.

    Brian> As such exporters are http servers that will get called by the
    Brian> prometheus server at an interval. My understanding is that there is no
    Brian> problem with two prometheus servers calling the same exporter at
    Brian> different intervals. i.e. they don't disturb each other and state is
    Brian> not reset on a scrape. If this is correct running the same exporter
    Brian> twice is just a waste of CPU and RAM since just one can be scraped
    Brian> from multiple servers and having multiple services that allow you to
    Brian> run the same exporter twice signals that you need to run them twice if
    Brian> running both prometheus 1 & 2.

I think that your reasoning has some has a weakness. I think that there
can be some reasons why two exporters of the same type run e.g:

- the two prometheus monitor a set of different service in the process
  of being upgraded, where the services whose data is collected by
  exporter foo-A are different (and so a different config is needed) by
  those whose data is collected by foo-B, where the first is collected
  by prometheus1 and the second by prometheus2

- the exporter needs to present the data to prometheus1 and 2 in
  different way (different aggregation, different precision) to the two
  monitoring agents, so one quick way may be to configure two of them,
  with different configuration parameters, and dismiss the one connected
  to prometheus1 when it will be... deleted.

but anyway, it isn't a great complication in the config files of the
exporters, they just take in their parent configuration attr as a
variable instead of as a constant. It may well become useful if there
will be a Prometheus3 someday. At the same time I'm against over
engineering the configuration so if you (you that have merge permission)
think that it's too much, it surely can be simplified. In that case I
think the configuration should emphasize that the configuration of the
exporters is somewhat independent from the two prometheus services and
that it doesn't belong to one in particular.
