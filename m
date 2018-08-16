From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rivet: fix hash broken by upstream
Date: Thu, 16 Aug 2018 19:36:40 +0000
Message-ID: <45141.c413660519@nixpkgs.nixlore.dev>
In-Reply-To: <45141@nixpkgs.nixlore.dev>
References: <45141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45141#issuecomment-413660519
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diff between tarballs:
```
diff -aru ../Rivet-2.6.1/analyses/pluginATLAS/ATLAS_2018_I1646686.cc Rivet-2.6.1/analyses/pluginATLAS/ATLAS_2018_I1646686.cc
--- ../Rivet-2.6.1/analyses/pluginATLAS/ATLAS_2018_I1646686.cc	2018-07-19 18:45:21.000000000 -0400
+++ Rivet-2.6.1/analyses/pluginATLAS/ATLAS_2018_I1646686.cc	2018-08-14 12:16:10.000000000 -0400
@@ -12,11 +12,11 @@
 namespace Rivet {


+  /// @brief All-hadronic ttbar at 13 TeV
   class ATLAS_2018_I1646686 : public Analysis {
+  public:

-    public:
       /// Constructor
-      /// @brief all-hadronic ttbar at 13 TeV
       DEFAULT_RIVET_ANALYSIS_CTOR(ATLAS_2018_I1646686);

       /// Book histograms and initialise projections before the run
Only in ../Rivet-2.6.1: result
diff -aru ../Rivet-2.6.1/src/Core/Particle.cc Rivet-2.6.1/src/Core/Particle.cc
--- ../Rivet-2.6.1/src/Core/Particle.cc	2018-08-13 18:29:23.000000000 -0400
+++ Rivet-2.6.1/src/Core/Particle.cc	2018-08-15 11:02:01.000000000 -0400
@@ -107,7 +107,7 @@
     if (genParticle() == nullptr) return rtn;
     if (isStable()) return rtn;
     /// @todo Remove this const mess crap when HepMC doesn't suck
-    cout << genParticle()->end_vertex() << endl;
+    //cout << genParticle()->end_vertex() << endl;
     GenVertexPtr gv = const_cast<GenVertexPtr>( genParticle()->end_vertex() );
     if (gv == nullptr) return rtn;
     /// @todo Would like to do this, but the range objects are broken
diff -aru ../Rivet-2.6.1/src/Projections/FastJets.cc Rivet-2.6.1/src/Projections/FastJets.cc
--- ../Rivet-2.6.1/src/Projections/FastJets.cc	2018-05-20 16:26:27.000000000 -0400
+++ Rivet-2.6.1/src/Projections/FastJets.cc	2018-08-14 12:28:45.000000000 -0400
@@ -198,6 +198,7 @@
   }


+  /// @todo "Automate" trimming as part of project() with pre-registered Filters
   Jet FastJets::trimJet(const Jet& input, const fastjet::Filter& trimmer) const {
     if (input.pseudojet().associated_cluster_sequence() != clusterSeq().get())
       throw Error("To trim a Rivet::Jet, its associated PseudoJet must have come from this FastJets' ClusterSequence");
```
